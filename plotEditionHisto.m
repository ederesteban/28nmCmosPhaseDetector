%% cambiar tight, también quitar grid

function [] = plotEdition(s)
    
    color = [    
        0.00, 0.45, 0.74;  % Azul (#0072BD)       
        0.85, 0.33, 0.10;  % Naranja (#D95319)   
        0.00, 0.45, 0.74;  % Azul (#0072BD)       
        0.85, 0.33, 0.10;  % Naranja (#D95319)  
        0.72, 0.53, 0.10;  % Ámbar Oscuro (#B6861B)       
        0.49, 0.18, 0.56;  % Púrpura (#7E2F8E)       
        %0.47, 0.67, 0.19;  % Verde (#l77AC30)       
        0.17, 0.59, 0.69;  % Cian Oscuro (#2C97B0)       
        0.64, 0.08, 0.18;  % Rojo (#A2142F)       

        0.00, 0.31, 0.62;  % Azul Marino (#00509E)
        0.65, 0.24, 0.06;  % Naranja Oscuro (#A63C10)
        %0.55, 0.42, 0.07;  % Marrón Amarillento (#8E6C0D)
        0.35, 0.13, 0.41;  % Violeta Oscuro (#5A2168)
        0.31, 0.49, 0.12;  % Verde Bosque (#4E7C20)
        0.12, 0.43, 0.52;  % Azul Grisáceo (#1E6F84)
        0.48, 0.06, 0.13;  % Rojo Carmesí (#7B1022)       

        0.20, 0.60, 0.80;  % Azul Cielo Oscuro (#339ACD)
        0.91, 0.49, 0.26;  % Naranja Claro (#E97D42)
        0.81, 0.63, 0.31;  % Ámbar Claro (#CFA14E)

        %0.8,0.8,0.8;   %gris
        %0, 0, 0;        % negro

        0.61, 0.34, 0.64;  % Lavanda Oscura (#9B57A3)
        0.59, 0.79, 0.38;  % Verde Claro (#97C960)
        0.35, 0.75, 0.82;  % Cian Claro (#59BFD3)
        0.75, 0.26, 0.34;  % Rojo Claro (#BF4257)            
    ];    

    % color = [
    %     0.00, 0.45, 0.74;  % Azul Brillante
    %     0.85, 0.33, 0.10;  % Naranja
    %     0.72, 0.53, 0.10;  % Ámbar Oscuro
    %     0.49, 0.18, 0.56;  % Púrpura
    %     0.17, 0.59, 0.69;  % Cian Oscuro
    %     0.64, 0.08, 0.18;  % Rojo
    % 
    %     0.20, 0.60, 0.80;  % Azul Cielo Oscuro
    %     0.91, 0.49, 0.26;  % Naranja Claro
    %     0.81, 0.63, 0.31;  % Ámbar Claro
    %     0.61, 0.34, 0.64;  % Lavanda
    %     0.35, 0.75, 0.82;  % Cian Claro
    %     0.75, 0.26, 0.34;  % Rojo Claro
    % 
    %     0.31, 0.49, 0.12;  % Verde Bosque
    %     0.59, 0.79, 0.38;  % Verde Claro
    %     0.48, 0.06, 0.13;  % Rojo Carmesí
    % 
    % 
    %     0.6, 0.6, 0.6   %gris
    %     0, 0, 0;        % negro
    % ];

    mark = {'none','o', '+', '*', '.', 'x', 's', 'd', '^', 'v', '>', '<', 'p', 'h'};

    ixColor=0;
    ixMark=1;

    hold on 


    if(isfield(s,'x') && isfield(s,'y'))               
        for i=1:numel(s.y)

            if(isfield(s,'color'))
                ixColor=s.color(i);
            else
                if(s.sameColor == 0 )
                    ixColor = ixColor + 1;
                    if(ixColor > length(color))
                        ixColor = 1;
                    end
                else
                    ixColor = 1;
                end                
            end
            
            if(s.mark == 1 )
                ixMark = ixMark + 1;
                if(ixMark > length(mark))
                    ixMark = 1;
                end
            else
                ixMark = 1;
            end
            % 
            % plot(s.x{i},s.y{i}, '-',... 
            %     'Color', color(ixColor,:), ... 
            %     'LineWidth', 1.5, ...
            %     'Marker', mark(ixMark), ...
            %     'MarkerFaceColor', color(ixColor,:), ...
            %     'MarkerEdgeColor', color(ixColor,:), ...
            %     'MarkerSize', 10 ...
            % );    
           
            h(i)=bar(s.x{i}, s.y{i}, 0.92, 'FaceColor', color(ixColor,:), 'FaceAlpha', 0.35, 'EdgeColor', color(ixColor,:), 'EdgeAlpha', 0.6);            
            plot(s.cx{i},s.cy{i}, '-',... 
                'Color', color(ixColor,:), ... 
                'LineWidth', 1.5, ...
                'Marker', mark(ixMark), ...
                'MarkerFaceColor', color(ixColor,:), ...
                'MarkerEdgeColor', color(ixColor,:), ...
                'MarkerSize', 10 ...
            ); 
            
        end

        ax=gca;      
        fontname("Times New Roman")

        if(isfield(s,'box'))
            box off;
            ax.XColor = 'none';  
            ax.YColor = 'none';
            if(s.box(1))
                ax.YAxisLocation = 'left';   
                ax.YColor='black';
            end
            if(s.box(2))
                ax.XAxisLocation = 'top';
                ax.XColor='black';
            end
            if(s.box(3))
                ax.YAxisLocation = 'right';
                ax.YColor='black';
            end
            if(s.box(4))
                ax.XColor = 'black';
            end

        else
            ax.Box = 'on';
            ax.XAxis.Visible = 'on'; % Oculta completamente el eje X                
            ax.YAxis.Visible = 'on';
        end
        ax.LineWidth = 1.5;            
    end

    if(isfield(s,'xLeft') && isfield(s,'yLeft'))
        yyaxis left;
        for i=1:numel(s.yLeft)            
            if(isfield(s,'sameColor'))
                ix=2;
            else
                if(ix>=length(color))
                    ix=1;
                else
                    ix=ix+1;
                end             
            end
            plot(s.xLeft{i},s.yLeft{i},'-','LineWidth', 2.0,'Color',color(ix,:));                    
        end
        ax=gca;
        
        fontname("Times New Roman")
        ax.Box = 'on';         
        ax.YAxis(1).Visible = 'on';
        ax.YAxis(1).Color= 'k';
        ax.LineWidth = 1.5;   
        ax.Position = [0.15, 0.15, 0.75, 0.75];
    end

    if(isfield(s,'xRight') && isfield(s,'yRight'))
        yyaxis right;       
        for i=1:numel(s.yRight)            
            if(isfield(s,'sameColor'))
                ix=3;
            else
                if(ix>=length(color))
                    ix=1;
                else
                    ix=ix+1;
                end             
            end
            plot(s.xRight{i},s.yRight{i},'-','LineWidth', 2.0,'Color',color(ix,:));                    
        end
        ax=gca;
        %fontname("cambria math")
        fontname("Times New Roman")
        ax.Box = 'on';
        %ax.XAxis(2).Visible = 'on'; % Oculta completamente el eje X        
        ax.YAxis(2).Visible = 'on';
        ax.YAxis(2).Color= 'k';
        ax.LineWidth = 1.5;             
    end

    if(isfield(s,'xLine') && isfield(s,'yLine'))
        for i=1:numel(s.xLine)
            plot(s.xLine{i},s.yLine{i},'--','LineWidth',1.5,'Color',[0.3 0.3 0.3]);                      
        end
    end    
    
    ax=gca;
    fontname("Times New Roman")       
    ax.LineWidth = 1.5;
      
    if(length(s.xlim)>1)        
        xlim([s.xlim]);  
    else
        xmin=inf;
        xmax=-inf;
        for k = 1:numel(s.x)
            xmin = min(xmin, min(s.x{k}));
            xmax = max(xmax, max(s.x{k}));        
        end
        dm=xmax-xmin;
        xlim([xmin-0.05*dm xmax+0.05*dm])
    end

   if(length(s.ylim)>1)        
        ylim([s.ylim]);  
    else
        ymin=inf;
        ymax=-inf;
        for k = 1:numel(s.y)
            ymin = min(ymin, min(s.y{k}));
            ymax = max(ymax, max(s.y{k}));        
        end
        dm=ymax-ymin;
        ylim([ymin-0.1*dm ymax+0.1*dm])
    end
    
    if(isfield(s,'ylimLeft'))
       yyaxis left
       ylim([s.ylimLeft]);        
    end

    if(isfield(s,'ylimRight'))
       yyaxis right
       ylim([s.ylimRight]);        
    end

    if(isfield(s,'xTicks'))
        xticks(s.xTicks.Values);
        if(isfield(s.xTicks, 'Labels'))
            xticklabels(s.xTicks.Labels)
        end        
        set(gca, 'TickLabelInterpreter', 'latex','FontName', 'Times New Roman');
		xtickangle(0)
    end

    if(isfield(s,'yTicks'))
        yticks(s.yTicks.Values);
        if(isfield(s.yTicks, 'Labels'))
            yticklabels(s.yTicks.Labels)
        end        
        set(gca, 'TickLabelInterpreter', 'latex','FontName', 'Times New Roman');
    end

	ax.XAxis.FontSize = 12;                
    ax.YAxis.FontSize = 12;
    
    if(isfield(s,'xtitle'))                
        xlabel(s.xtitle,'Interpreter','latex','FontName', 'Times New Roman');                
    end

    if(isfield(s,'ytitle'))
        ylabel(s.ytitle,'Interpreter','latex','FontName', 'Times New Roman');
    end

    if(isfield(s,'ytitleLeft'))
        yyaxis left
        ylabel(s.ytitleLeft,'Interpreter','latex','FontName', 'Times New Roman');
        ax.YAxis(1).FontSize = 12;
    end

    if(isfield(s,'ytitleRight'))
        yyaxis right
        ylabel(s.ytitleRight,'Interpreter','latex','FontName', 'Times New Roman');
        ax.YAxis(2).FontSize = 12;
    end

    if(isfield(s,'title'))
        title(s.title, 'FontSize', 12,'FontName', 'Times New Roman');
    end
    
    if(isfield(s,'legend'))      
        %lgd=legend(s.legend(2:end),'Location',s.legend(1),'Interpreter', 'latex','FontName', 'Times New Roman');            
        lgd=legend([h(1) h(2)], s.legend(1:end),'Interpreter', 'latex','FontName', 'Times New Roman');            
        lgd.FontSize = 11;
        lgd.LineWidth = 0.5;
        if(isfield(s,'legendPosition'))
            %lgd.Units = 'centimeters';
            lgd.Position = s.legendPosition;
        end
        if(isfield(s,'legendLocation'))
            lgd.Location = s.legendLocation;
        end        
        
    end       

    if(isfield(s,'text'))
        for i=1:length(s.text)
            text(s.xText(i),s.yText(i), [s.text(i)],'Color',color(i,:),'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'center','Interpreter', 'latex','FontSize', 12);
        end
    end
    %grid on;
    if(isfield(s,'fileName'))            

           set(gcf, 'Units', 'inches', 'Position', [24 3 s.dimension]);
           set(gca, 'Color', 'none','Layer', 'top');  % Fondo del gráfico transparente
            %set(gcf, 'Color', 'none');  % Fondo de la figura transparente
            % tightfig;
        
        if(s.latexFile == 1)
            set(gca, 'Color', 'none','Layer', 'top');  % Fondo del gráfico transparente
            set(gcf, 'Color', 'none');  % Fondo de la figura transparente

            ax = findall(gcf,'Type','axes');
            set(ax,'Color','none')

            %tightfig;       
            %export_fig(gcf, ['../../02_latex/fig/',s.fileName, '.eps'], '-eps', '-r300');
            %export_fig(gcf, ['../../02_latex/fig/figs/',s.fileName, '.png'], '-png', '-r600');
            %export_fig(gcf, ['../02_latex/IEEE_2/',s.fileName, '.png'], '-png', '-r600');
            export_fig(gcf, [s.fileName, '.png'], '-png', '-r600');
            disp('Latex figures done')
            
            %tightfig;
            % export_fig(gcf, [s.fileName, '.png'], '-png', '-r600');             
            disp('PNG figure done')
            disp(' ')
            %export_fig(gcf, [s.fileName, '.eps'], '-eps', '-r300');
            %disp('EPS figure done')
        else
            disp('No image printed')
        end

        if (isfield(s,'presentationFile') && s.presentationFile==1)        

         c = [1 1 1] * 0.899;
    
        % Cambia el color de las líneas
        lines = findall(gca, 'Type', 'Line'); 
        set(lines, 'Color', c);

        % Cambia el color de los puntos de dispersión (plot con marcadores)
        for k = 1:length(lines)
            if isprop(lines(k), 'Marker') && ~strcmp(lines(k).Marker, 'none')
                lines(k).MarkerEdgeColor = c;  % blanco
                if isprop(lines(k), 'MarkerFaceColor') && ~strcmp(lines(k).MarkerFaceColor, 'none')
                    lines(k).MarkerFaceColor = c;  % blanco si tiene relleno
                end
            end
        end
    
        % Cambia el color de los objetos scatter
        scatters = findall(gca, 'Type', 'Scatter');
        for k = 1:length(scatters)
            scatters(k).MarkerEdgeColor = c;
            scatters(k).MarkerFaceColor = c;
        end
    
        % Fondo transparente
        set(gca, 'Color', 'none');
        set(gcf, 'Color', 'none');
    
        % Título y textos en gris claro
        ax.Title.Color = c;
        texts = findall(gcf, 'Type', 'Text');
        set(texts, 'Color', c);
    
        ax.GridColor = c;
        ax.MinorGridColor = c;
        ax.GridAlpha = 0.95;       % transparencia de la cuadrícula
        ax.MinorGridAlpha = 0.9;

        % Colorea sólo los ejes activos según s.box
        if isfield(s, 'box')
            if s.box(1) && strcmp(ax.YAxisLocation, 'left')
                ax.YColor = c;
            end
            if s.box(2) && strcmp(ax.XAxisLocation, 'top')
                ax.XColor = c;
            end
            if s.box(3) && strcmp(ax.YAxisLocation, 'right')
                ax.YColor = c;
            end
            if s.box(4)
                ax.XColor = c;
            end
        else
            ax.XColor = c;
            ax.YColor = c;
        end
    
        % Ajuste de tamaño y posición para exportación limpia
        set(gcf, 'Units', 'inches', 'Position', [5 5 s.dimPresentation]);
        ax.Units = 'normalized';
        drawnow;
    
        ti = ax.TightInset;
        %ax.Position = [ti(1), ti(2), 1 - ti(1) - ti(3), 1 - ti(2) - ti(4)];
    
        % Exporta imagen para presentación
        export_fig(gcf, [s.fileName, '_ppt.png'], '-r300');
    
        disp('Image for presentation');

        end        
    end
        
end